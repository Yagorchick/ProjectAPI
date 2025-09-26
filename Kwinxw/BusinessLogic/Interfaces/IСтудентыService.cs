using DataAccess.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace BusinessLogic.Interfaces
{
    public interface IСтудентыService
    {
        Task<List<Студенты>> GetAll();
        Task<Студенты> GetById(int id);
        Task Create(Студенты model);
        Task Update(Студенты model);
        Task Delete(int id);
    }
}
