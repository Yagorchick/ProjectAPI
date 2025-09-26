using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using DataAccess.Interfaces;
using DataAccess.Models;
using DataAccess.Repositories;


namespace DataAccess.Wrapper
{
    public class RepositoryWrapper : IRepositoryWrapper
    {
        private SqlContext _repoContext;
        private IСтудентыRepository _user;

        public IСтудентыRepository Студенты
        {
            get
            {
                if (_user == null)
                {
                    _user = new СтудентыRepository(_repoContext);
                }
                return _user;
            }
        }

        public RepositoryWrapper(SqlContext repositoryContext)
        {
            _repoContext = repositoryContext;
        }

        public void Save()
        {
            _repoContext.SaveChanges();
        }
    }
}
