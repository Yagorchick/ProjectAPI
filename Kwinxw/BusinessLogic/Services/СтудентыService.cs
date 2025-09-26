using BusinessLogic.Interfaces;
using DataAccess.Models;
using DataAccess.Wrapper;
using Microsoft.EntityFrameworkCore;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace BusinessLogic.Services
{
    public class СтудентыService : IСтудентыService
    {
        private IRepositoryWrapper _repositoryWrapper;

        public СтудентыService(IRepositoryWrapper repositoryWrapper)
        {
            _repositoryWrapper = repositoryWrapper;
        }

        public Task<List<Студенты>> GetAll()
        {
            return _repositoryWrapper.Студенты.FindAll().ToListAsync();
        }

        public Task<Студенты> GetById(int id)
        {
            var user = _repositoryWrapper.Студенты
                .FindByCondition(x => x.IdСтудента == id).First();
            return Task.FromResult(user);
        }

        public Task Create(Студенты model)
        {
            _repositoryWrapper.Студенты.Create(model);
            _repositoryWrapper.Save();
            return Task.CompletedTask;
        }

        public Task Update(Студенты model)
        {
            _repositoryWrapper.Студенты.Update(model);
            _repositoryWrapper.Save();
            return Task.CompletedTask;
        }

        public Task Delete(int id)
        {
            var user = _repositoryWrapper.Студенты
                .FindByCondition(x => x.IdСтудента == id).First();

            _repositoryWrapper.Студенты.Delete(user);
            _repositoryWrapper.Save();
            return Task.CompletedTask;
        }
    }
}
